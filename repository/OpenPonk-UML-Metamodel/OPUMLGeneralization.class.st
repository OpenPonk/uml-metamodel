"
A Generalization is a taxonomic relationship between a more general Classifier and a more specific Classifier. Each instance of the specific Classifier is also an instance of the general Classifier. The specific Classifier inherits the features of the more general Classifier. A Generalization is owned by the specific Classifier.
"
Class {
	#name : 'OPUMLGeneralization',
	#superclass : 'OPUMLElement',
	#instVars : [
		'generalizationSets',
		'general',
		'isSubstitutable',
		'specific'
	],
	#category : 'OpenPonk-UML-Metamodel-Classification',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Classification'
}

{ #category : 'accessing' }
OPUMLGeneralization >> general [
	"The general classifier in the Generalization relationship."
	^ general
]

{ #category : 'accessing' }
OPUMLGeneralization >> general: aClassifier [
	"The general classifier in the Generalization relationship."
	general := aClassifier
]

{ #category : 'accessing' }
OPUMLGeneralization >> generalizationSets [
	"Represents a set of instances of Generalization.  A Generalization may appear in many GeneralizationSets."
	^ generalizationSets ifNil: [ generalizationSets := OPUMLManyToManyLinks on: self identity opposite: #generalizations ]
]

{ #category : 'accessing' }
OPUMLGeneralization >> generalizationSets: aGeneralizationSet [
	"Represents a set of instances of Generalization.  A Generalization may appear in many GeneralizationSets."
	self generalizationSets replaceAllWith: aGeneralizationSet
]

{ #category : 'initialization' }
OPUMLGeneralization >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
	}
]

{ #category : 'initialization' }
OPUMLGeneralization >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Generalization put: self.
]

{ #category : 'accessing' }
OPUMLGeneralization >> isSubstitutable [
	"Indicates whether the specific Classifier can be used wherever the general Classifier can be used. If true, the execution traces of the specific Classifier shall be a superset of the execution traces of the general Classifier. If false, there is no such constraint on execution traces. If unset, the modeler has not stated whether there is such a constraint or not."
	^ isSubstitutable ifNil: [ isSubstitutable := true ]
]

{ #category : 'accessing' }
OPUMLGeneralization >> isSubstitutable: aBoolean [
	"Indicates whether the specific Classifier can be used wherever the general Classifier can be used. If true, the execution traces of the specific Classifier shall be a superset of the execution traces of the general Classifier. If false, there is no such constraint on execution traces. If unset, the modeler has not stated whether there is such a constraint or not."
	isSubstitutable := aBoolean
]

{ #category : 'printing' }
OPUMLGeneralization >> printOn: aStream [

	super printOn: aStream.
	aStream << '('.
	self specific
		ifNil: [ aStream << 'nil' ]
		ifNotNil: [ :element | element printAsClassifierNameOn: aStream ].
	aStream << ' -> '.
	self general
		ifNil: [ aStream << 'nil' ]
		ifNotNil: [ :element | element printAsClassifierNameOn: aStream ].
	aStream << ')'
]

{ #category : 'accessing - Relationship' }
OPUMLGeneralization >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self general ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self specific ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLGeneralization >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self specific ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLGeneralization >> specific [
	"The specializing Classifier in the Generalization relationship."
	^ specific
]

{ #category : 'accessing' }
OPUMLGeneralization >> specific: aClassifier [
	"The specializing Classifier in the Generalization relationship."
	| anOldSpecific |
	anOldSpecific := specific.
	specific := aClassifier.
	(OPUMLToOneLink on: self identity slot: #specific:)
		oppositeToMany: #generalizations;
		updateFrom: anOldSpecific to: specific
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLGeneralization >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self general ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

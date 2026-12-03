"
A TemplateBinding is a DirectedRelationship between a TemplateableElement and a template. A TemplateBinding specifies the TemplateParameterSubstitutions of actual parameters for the formal parameters of the template.
"
Class {
	#name : 'OPUMLTemplateBinding',
	#superclass : 'OPUMLElement',
	#instVars : [
		'parameterSubstitutions',
		'signature',
		'boundElement'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'accessing' }
OPUMLTemplateBinding >> boundElement [
	"The TemplateableElement that is bound by this TemplateBinding."
	^ boundElement
]

{ #category : 'accessing' }
OPUMLTemplateBinding >> boundElement: aTemplateableElement [
	"The TemplateableElement that is bound by this TemplateBinding."
	| anOldBoundElement |
	anOldBoundElement := boundElement.
	boundElement := aTemplateableElement.
	(OPUMLToOneLink on: self identity slot: #boundElement:)
		oppositeToMany: #templateBindings;
		updateFrom: anOldBoundElement to: boundElement
]

{ #category : 'initialization' }
OPUMLTemplateBinding >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
	}
]

{ #category : 'initialization' }
OPUMLTemplateBinding >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateBinding put: self.
]

{ #category : 'accessing' }
OPUMLTemplateBinding >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self parameterSubstitutions do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLTemplateBinding >> parameterSubstitutions [
	"The TemplateParameterSubstitutions owned by this TemplateBinding."
	^ parameterSubstitutions ifNil: [ parameterSubstitutions := (OPUMLToManyLinks on: self identity opposite: #templateBinding:) slotSelector: #parameterSubstitutions; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLTemplateBinding >> parameterSubstitutions: aTemplateParameterSubstitution [
	"The TemplateParameterSubstitutions owned by this TemplateBinding."
	self parameterSubstitutions replaceAllWith: aTemplateParameterSubstitution
]

{ #category : 'accessing - Relationship' }
OPUMLTemplateBinding >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self boundElement ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self signature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLTemplateBinding >> signature [
	"The TemplateSignature for the template that is the target of this TemplateBinding."
	^ signature
]

{ #category : 'accessing' }
OPUMLTemplateBinding >> signature: aTemplateSignature [
	"The TemplateSignature for the template that is the target of this TemplateBinding."
	signature := aTemplateSignature
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLTemplateBinding >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self boundElement ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLTemplateBinding >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self signature ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

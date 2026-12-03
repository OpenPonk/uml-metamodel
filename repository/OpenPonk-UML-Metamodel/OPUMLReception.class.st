"
A Reception is a declaration stating that a Classifier is prepared to react to the receipt of a Signal.
"
Class {
	#name : 'OPUMLReception',
	#superclass : 'OPUMLElement',
	#instVars : [
		'signal'
	],
	#category : 'OpenPonk-UML-Metamodel-SimpleClassifiers',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'SimpleClassifiers'
}

{ #category : 'accessing - NamedElement' }
OPUMLReception >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> concurrency [
	^ (sharedGeneralizations at: #BehavioralFeature) concurrency
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> concurrency: aCallConcurrencyKind [
	(sharedGeneralizations at: #BehavioralFeature) concurrency: aCallConcurrencyKind
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - Feature' }
OPUMLReception >> featuringClassifier [
	"The Classifiers that have this Feature as a feature."
	self == self identity ifFalse: [ ^ self identity featuringClassifier ].
	^ nil
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'initialization' }
OPUMLReception >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #BehavioralFeature.
	}
]

{ #category : 'initialization' }
OPUMLReception >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Feature put: (OPUMLFeature newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #BehavioralFeature put: (OPUMLBehavioralFeature newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Reception put: self.
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> isAbstract [
	^ (sharedGeneralizations at: #BehavioralFeature) isAbstract
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> isAbstract: aBoolean [
	(sharedGeneralizations at: #BehavioralFeature) isAbstract: aBoolean
]

{ #category : 'accessing - RedefinableElement' }
OPUMLReception >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLReception >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Feature' }
OPUMLReception >> isStatic [
	^ (sharedGeneralizations at: #Feature) isStatic
]

{ #category : 'accessing - Feature' }
OPUMLReception >> isStatic: aBoolean [
	(sharedGeneralizations at: #Feature) isStatic: aBoolean
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> methods [
	^ (sharedGeneralizations at: #BehavioralFeature) methods
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> methods: aBehavior [
	(sharedGeneralizations at: #BehavioralFeature) methods: aBehavior
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLReception >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> ownedParameterSets [
	^ (sharedGeneralizations at: #BehavioralFeature) ownedParameterSets
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> ownedParameterSets: aParameterSet [
	(sharedGeneralizations at: #BehavioralFeature) ownedParameterSets: aParameterSet
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> ownedParameters [
	^ (sharedGeneralizations at: #BehavioralFeature) ownedParameters
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> ownedParameters: aParameter [
	(sharedGeneralizations at: #BehavioralFeature) ownedParameters: aParameter
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLReception >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> raisedExceptions [
	^ (sharedGeneralizations at: #BehavioralFeature) raisedExceptions
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLReception >> raisedExceptions: aType [
	(sharedGeneralizations at: #BehavioralFeature) raisedExceptions: aType
]

{ #category : 'accessing - RedefinableElement' }
OPUMLReception >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ #(  )
]

{ #category : 'accessing - RedefinableElement' }
OPUMLReception >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLReception >> signal [
	"The Signal that this Reception handles."
	^ signal
]

{ #category : 'accessing' }
OPUMLReception >> signal: aSignal [
	"The Signal that this Reception handles."
	signal := aSignal
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLReception >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]

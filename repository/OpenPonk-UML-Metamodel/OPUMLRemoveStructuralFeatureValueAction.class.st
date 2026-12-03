"
A RemoveStructuralFeatureValueAction is a WriteStructuralFeatureAction that removes values from a StructuralFeature.
"
Class {
	#name : 'OPUMLRemoveStructuralFeatureValueAction',
	#superclass : 'OPUMLElement',
	#instVars : [
		'removeAt',
		'isRemoveDuplicates'
	],
	#category : 'OpenPonk-UML-Metamodel-Actions',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Actions'
}

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> activity [
	^ (sharedGeneralizations at: #ActivityNode) activity
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> activity: anActivity [
	(sharedGeneralizations at: #ActivityNode) activity: anActivity
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> context [
	^ (sharedGeneralizations at: #Action) context
]

{ #category : 'accessing - ExecutableNode' }
OPUMLRemoveStructuralFeatureValueAction >> handlers [
	^ (sharedGeneralizations at: #ExecutableNode) handlers
]

{ #category : 'accessing - ExecutableNode' }
OPUMLRemoveStructuralFeatureValueAction >> handlers: anExceptionHandler [
	(sharedGeneralizations at: #ExecutableNode) handlers: anExceptionHandler
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inGroups [
	"ActivityGroups containing the ActivityNode."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity inGroups ].
	collectedElements := OrderedCollection new.
	self inInterruptibleRegions do: [ :each | collectedElements addIfNotPresent: each ].
	self inPartitions do: [ :each | collectedElements addIfNotPresent: each ].
	self inStructuredNode ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inInterruptibleRegions [
	^ (sharedGeneralizations at: #ActivityNode) inInterruptibleRegions
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inInterruptibleRegions: anInterruptibleActivityRegion [
	(sharedGeneralizations at: #ActivityNode) inInterruptibleRegions: anInterruptibleActivityRegion
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inPartitions [
	^ (sharedGeneralizations at: #ActivityNode) inPartitions
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inPartitions: anActivityPartition [
	(sharedGeneralizations at: #ActivityNode) inPartitions: anActivityPartition
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inStructuredNode [
	^ (sharedGeneralizations at: #ActivityNode) inStructuredNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> inStructuredNode: aStructuredActivityNode [
	(sharedGeneralizations at: #ActivityNode) inStructuredNode: aStructuredActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> incomings [
	^ (sharedGeneralizations at: #ActivityNode) incomings
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> incomings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) incomings: anActivityEdge
]

{ #category : 'initialization' }
OPUMLRemoveStructuralFeatureValueAction >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #WriteStructuralFeatureAction.
	}
]

{ #category : 'initialization' }
OPUMLRemoveStructuralFeatureValueAction >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityNode put: (OPUMLActivityNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ExecutableNode put: (OPUMLExecutableNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Action put: (OPUMLAction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #StructuralFeatureAction put: (OPUMLStructuralFeatureAction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #WriteStructuralFeatureAction put: (OPUMLWriteStructuralFeatureAction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RemoveStructuralFeatureValueAction put: self.
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> inputs [
	"The ordered set of InputPins representing the inputs to the Action."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity inputs ].
	collectedElements := OrderedCollection new.
	self object ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self removeAt ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self value ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLRemoveStructuralFeatureValueAction >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLRemoveStructuralFeatureValueAction >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> isLocallyReentrant [
	^ (sharedGeneralizations at: #Action) isLocallyReentrant
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> isLocallyReentrant: aBoolean [
	(sharedGeneralizations at: #Action) isLocallyReentrant: aBoolean
]

{ #category : 'accessing' }
OPUMLRemoveStructuralFeatureValueAction >> isRemoveDuplicates [
	"Specifies whether to remove duplicates of the value in nonunique StructuralFeatures."
	^ isRemoveDuplicates ifNil: [ isRemoveDuplicates := false ]
]

{ #category : 'accessing' }
OPUMLRemoveStructuralFeatureValueAction >> isRemoveDuplicates: aBoolean [
	"Specifies whether to remove duplicates of the value in nonunique StructuralFeatures."
	isRemoveDuplicates := aBoolean
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> localPostconditions [
	^ (sharedGeneralizations at: #Action) localPostconditions
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> localPostconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPostconditions: aConstraint
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> localPreconditions [
	^ (sharedGeneralizations at: #Action) localPreconditions
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> localPreconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPreconditions: aConstraint
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - StructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> object [
	^ (sharedGeneralizations at: #StructuralFeatureAction) object
]

{ #category : 'accessing - StructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> object: anInputPin [
	(sharedGeneralizations at: #StructuralFeatureAction) object: anInputPin
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> outgoings [
	^ (sharedGeneralizations at: #ActivityNode) outgoings
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> outgoings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) outgoings: anActivityEdge
]

{ #category : 'accessing - Action' }
OPUMLRemoveStructuralFeatureValueAction >> outputs [
	"The ordered set of OutputPins representing outputs from the Action."
	self == self identity ifFalse: [ ^ self identity outputs ].
	^ self result ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLRemoveStructuralFeatureValueAction >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self handlers do: [ :each | collectedElements addIfNotPresent: each ].
	self localPostconditions do: [ :each | collectedElements addIfNotPresent: each ].
	self localPreconditions do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self object ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self removeAt ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self result ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self value ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLRemoveStructuralFeatureValueAction >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedNodes asArray
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> redefinedNodes [
	^ (sharedGeneralizations at: #ActivityNode) redefinedNodes
]

{ #category : 'accessing - ActivityNode' }
OPUMLRemoveStructuralFeatureValueAction >> redefinedNodes: anActivityNode [
	(sharedGeneralizations at: #ActivityNode) redefinedNodes: anActivityNode
]

{ #category : 'accessing - RedefinableElement' }
OPUMLRemoveStructuralFeatureValueAction >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLRemoveStructuralFeatureValueAction >> removeAt [
	"An InputPin that provides the position of an existing value to remove in ordered, nonunique structural features. The type of the removeAt InputPin is UnlimitedNatural, but the value cannot be zero or unlimited."
	^ removeAt
]

{ #category : 'accessing' }
OPUMLRemoveStructuralFeatureValueAction >> removeAt: anInputPin [
	"An InputPin that provides the position of an existing value to remove in ordered, nonunique structural features. The type of the removeAt InputPin is UnlimitedNatural, but the value cannot be zero or unlimited."
	| anOldRemoveAt |
	anOldRemoveAt := removeAt.
	removeAt := anInputPin.
	(OPUMLToOneLink on: self identity slot: #removeAt:)
		beComposite;
		updateFrom: anOldRemoveAt to: removeAt
]

{ #category : 'accessing - WriteStructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> result [
	^ (sharedGeneralizations at: #WriteStructuralFeatureAction) result
]

{ #category : 'accessing - WriteStructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> result: anOutputPin [
	(sharedGeneralizations at: #WriteStructuralFeatureAction) result: anOutputPin
]

{ #category : 'accessing - StructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> structuralFeature [
	^ (sharedGeneralizations at: #StructuralFeatureAction) structuralFeature
]

{ #category : 'accessing - StructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> structuralFeature: aStructuralFeature [
	(sharedGeneralizations at: #StructuralFeatureAction) structuralFeature: aStructuralFeature
]

{ #category : 'evaluating' }
OPUMLRemoveStructuralFeatureValueAction >> value [
	^ (sharedGeneralizations at: #WriteStructuralFeatureAction) value
]

{ #category : 'accessing - WriteStructuralFeatureAction' }
OPUMLRemoveStructuralFeatureValueAction >> value: anInputPin [
	(sharedGeneralizations at: #WriteStructuralFeatureAction) value: anInputPin
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLRemoveStructuralFeatureValueAction >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
